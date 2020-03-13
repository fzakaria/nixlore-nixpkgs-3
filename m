From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 63: vorbis-tools-1.4.0: 5 advisories
Date: Fri, 13 Mar 2020 08:44:30 +0000
Message-ID: <57191.c598612327@nixpkgs.nixlore.dev>
In-Reply-To: <57191@nixpkgs.nixlore.dev>
References: <57191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57191#issuecomment-598612327
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * [x]  [CVE-2014-9638](https://nvd.nist.gov/vuln/detail/CVE-2014-9638) (nixos-19.03)
> * [x]  [CVE-2014-9639](https://nvd.nist.gov/vuln/detail/CVE-2014-9639) (nixos-19.03)
> * [x]  [CVE-2015-6749](https://nvd.nist.gov/vuln/detail/CVE-2015-6749) (nixos-19.03)

Can be fixed by bumping the debian patchseries we pull from -6 to -11.

> * [x]  [CVE-2014-9640](https://nvd.nist.gov/vuln/detail/CVE-2014-9640) (nixos-19.03)

Already fixed by the -6 debian patchseries.

> * [x]  [CVE-2017-11331](https://nvd.nist.gov/vuln/detail/CVE-2017-11331) (nixos-19.03)

Fixed, indirectly, by the patches for CVE-2014-9638 and CVE-2014-9639 (above). This CVE was a fulldisclosure publication, so it didn't get triaged and fixed... But it is fixed.

Conclusion: we can close this bug by pulling in the new debian patch series from 1.4.0-11 (up from 1.4.0-6). Sending PRs.
