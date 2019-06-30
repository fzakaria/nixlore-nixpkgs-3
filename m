From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [19.03] gnupg: change default keyserver to non-SKS
Date: Sun, 30 Jun 2019 23:13:39 +0000
Message-ID: <63964.c507075222@nixpkgs.nixlore.dev>
In-Reply-To: <63964@nixpkgs.nixlore.dev>
References: <63964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63964#issuecomment-507075222
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backwards-incompatibilities:
* The content base of keys.openpgp.org is running from a dump of sks-keyservers.org, which therefore doesn't include the latest additions
* It becomes impossible to do `--recv-key` with anything other than a fingerprint or a verified email address, which will likely, when coupled with the fact there are currently ~2k verified email addresses, kill a lot of tutorials and workflows when using `gpg --recv-key`, as well as probably some ill-written scripts
* Third-party signatures are no longer fetched along with a key, which means that web-of-trust validation becomes impossible, which breaks all the remaining tutorials and workflows, and most likely lots of scripts that rely on `auto-key-locate` or similar to fetch keys and then verify them by WoT
* UIDs are stripped and only verified UIDs are downloadable, which means human usage becomes really really weird (eg. I guess it makes for a broken enigmail UI for all but the 2k verified email addresses, in addition to the no-WoT issue meaning no key would ever show as validated except the ones that had been downloaded before this change)

Seriousness of the issue:
* The issue has been known and discussed for years. For instance, I have references to `trollwot` since early 2016 in my inbox from gnupg-users@gnupg.org (and my email archives from before late 2015 are not easily searchable)
* The issue is a denial-of-service on gnupg installations that download a poisoned key from sks-keyservers, that is coupled with an issue that sks-keyservers let anyone poison any key
* The impact of the denial-of-service is that gnupg is going to basically fail every time it attempts to use the key, which is going to be pretty often though not always
* The denial-of-service condition can be recovered from by:
  * Deleting the affected key(s) (currently 3 known ones) from the keyring and re-importing them from a known-good source, or
  * Scrubbing the keys from untrusted signatures (which is actually much harder to do, though not impossible)

Why the issue is making noise now, while it had been more or less ignored in the wider world until now (though this issue is one of those that prompted development of the software keys.openpgp.org runs and it has been discussed lots of time):
* Now one person has started actually exploiting this well-known issue
* It directly affects a handful of human people (3 as far as I know, right now), which are therefore naturally emotionally affected

Other mitigations:
* As far as I know, `import-clean` is the only other mitigation. It should protect against most non-targeted attacks, but would not protect against a targeted attack.

So, with all of the above facts now known, my opinion is that this issue is not actually that bad. And that, actually, the fix would, for the stable channel, cause more damage (by breaking all scripts that rely on talking to keyservers and/or using the WoT) than the initial issue causes damage.

On the other hand, turning on `import-clean` still has a small likelihood of breaking scripts, and does not protect against targeted attacks. But it does protect against non-targeted attacks, and its likelihood of breaking scripts stays really low.

So I think the path we should choose forward should be:
1. Enable `import-clean` by default
2. Send out a security advisory telling people that we are not forcing this change upon them for the above-mentioned backwards-incompatibility reasons, but that they should fix their systems and either set their keyserver manually or use the patched GnuPG that would be available under another attribute name if they have multiple users and want to generically change the default
