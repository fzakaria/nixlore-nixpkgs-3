From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 63: openjpeg-2.3.0: 8 advisories
Date: Fri, 13 Mar 2020 07:54:19 +0000
Message-ID: <57180.c598595837@nixpkgs.nixlore.dev>
In-Reply-To: <57180@nixpkgs.nixlore.dev>
References: <57180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57180#issuecomment-598595837
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What a bounty of CVEs!

There is a 2.3.1 patch release that seems to include most of these:

> * [x]  [CVE-2017-17479](https://nvd.nist.gov/vuln/detail/CVE-2017-17479) (nixos-19.03)

https://github.com/uclouvain/openjpeg/issues/1044 , in 2.3.1.

> * [x]  [CVE-2018-14423](https://nvd.nist.gov/vuln/detail/CVE-2018-14423) (nixos-19.03)

https://github.com/uclouvain/openjpeg/issues/1123 , in 2.3.1.

> * [x]  [CVE-2018-16375](https://nvd.nist.gov/vuln/detail/CVE-2018-16375) (nixos-19.03)

https://github.com/uclouvain/openjpeg/issues/1126 , in 2.3.1.

> * [ ]  [CVE-2018-16376](https://nvd.nist.gov/vuln/detail/CVE-2018-16376) (nixos-19.03)

https://github.com/uclouvain/openjpeg/issues/1127 , not fixed upstream.

> * [x]  [CVE-2018-5727](https://nvd.nist.gov/vuln/detail/CVE-2018-5727) (nixos-19.03)

https://github.com/uclouvain/openjpeg/issues/1053 , in 2.3.1.

> * [x]  [CVE-2018-5785](https://nvd.nist.gov/vuln/detail/CVE-2018-5785) (nixos-19.03)

https://github.com/uclouvain/openjpeg/issues/1057 , in 2.3.1.

> * [x]  [CVE-2018-6616](https://nvd.nist.gov/vuln/detail/CVE-2018-6616) (nixos-19.03)

https://github.com/uclouvain/openjpeg/issues/1059 , in 2.3.1.

> * [ ]  [CVE-2019-6988](https://nvd.nist.gov/vuln/detail/CVE-2019-6988) (nixos-19.03)

https://github.com/uclouvain/openjpeg/issues/1178 , not fixed upstream.

So, upgrading to 2.3.1 will fix all the CVEs that are fixed upstream... But it still leaves 2 unfixed CVEs. Unfortunately openjpeg is a widely used package, marking it insecure would break a large package closure.

I will send a PR to upgrade to 2.3.1 at least, but we need to decide what to do about the unfixed CVEs.
