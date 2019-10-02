From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 76: vorbis-tools-1.4.0: 5 advisories
Date: Wed, 02 Oct 2019 09:00:00 +0000
Message-ID: <70131.c537403117@nixpkgs.nixlore.dev>
In-Reply-To: <70131@nixpkgs.nixlore.dev>
References: <70131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70131#issuecomment-537403117
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have patches for most of these but bulk-imported from debian in a .tar.xz source, so vulnix doesn't know about them. Upstream has had no release in 4-5 years :(

* CVE-2014-9638, CVE-2014-9639: 0016-Validate-channel-count-in-audio-header.patch
* CVE-2014-9640: 0009-Fix-oggenc-crash-on-closing-raw-input-files.patch
* CVE-2015-6749: 0015-Fix-Large-alloca-on-bad-AIFF-input-CVE-2015-6749.patch
* CVE-2017-11331: mitigated by 0016-Validate-channel-count-in-audio-header.patch (https://security-tracker.debian.org/tracker/CVE-2017-11331)

I think we're good to whitelist all 5 of these.
