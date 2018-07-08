From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Dwarf Fortress refactors
Date: Sun, 08 Jul 2018 06:18:42 +0000
Message-ID: <43085.c403265463@nixpkgs.nixlore.dev>
In-Reply-To: <43085@nixpkgs.nixlore.dev>
References: <43085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43085#issuecomment-403265463
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should this take into account the correct versions of unfuck and dfhack to use for each DF version?

Generally their releases follow DF versions, except for the build bug we found that prevented unfuck from loading when dfhack was enabled, so we'd actually use 0.44.11.1 for version 0.44.11 (ugh):

* 0.44.11: https://github.com/svenstaro/dwarf_fortress_unfuck/releases/tag/0.44.11.1
* (ignore, this is the one I had to patch on build) https://github.com/svenstaro/dwarf_fortress_unfuck/releases/tag/0.44.11
* 0.44.10: https://github.com/svenstaro/dwarf_fortress_unfuck/releases/tag/0.44.10

So, maybe a structure like this would work for the JSON:
```
"0.44.11": {
    "linux": "<linux hash>",
    "linux32": "<linux32 hash>",
    "osx": "<osx hash>",
    "osx32": "<osx32 (people still use that?) hash>",
    "dfhackVersion": "0.44.11-beta2.1",
    "unfuckVersion": "0.44.11.1"
}
```
And, that way, if we wanted to do an experimental release without dfhack, it'd look something like this:
```
"0.44.12": {
    "linux": "<linux hash>",
    "linux32": "<linux32 hash>",
    "osx": "<osx hash>",
    "osx32": "<osx32 (people still use that?) hash>",
    "dfhackVersion": null,
    "unfuckVersion": "0.44.12"
}
```
Also, 0.44.12 is out as of today, so here we go again. Want to avoid submitting any changes to the package until this is merged, since this looks like a better structure for picking the version to install.
