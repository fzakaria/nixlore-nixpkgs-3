From: "petersjt014" <petersjt014@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch p7zip to actively maintained fork
Date: Fri, 22 May 2020 05:12:49 +0000
Message-ID: <88147.c632485388@nixpkgs.nixlore.dev>
In-Reply-To: <88147@nixpkgs.nixlore.dev>
References: <88147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88147#issuecomment-632485388
X-GitHub-Login: petersjt014
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are CVE lists for [7zip](https://www.cvedetails.com/vulnerability-list.php?vendor_id=9220&product_id=0) and [pzip](https://www.cvedetails.com/vulnerability-list.php?vendor_id=9220&product_id=30936).

The nixfile's four patches are:
- CVE-2016-9296
- CVE-2017-17969
- CVE-2018-5996
- CVE-2018-10115

Szcnick's fork [seems to have all 4](https://github.com/szcnick/p7zip/blob/036f733357910649bfbcd1af8b7f2bee3df05b18/ChangeLog), although 2018-10115 is only noted [here](https://github.com/szcnick/p7zip/pull/11) (also CVE-2015-1038 is listed under 15.14 in the changelog).

Assuming Szcnick's fixes are good (and that 2015-1038 is a non-issue, which I think it is), switching now would provide equal security plus zstd support and the other new features.

Going off the [7zip](https://www.cvedetails.com/vulnerability-list.php?vendor_id=9220&product_id=0) list, I _think_ this is what we got so far:

CVE | has patch | last vuln | note
--|--|--|--
CVE-2008-6536 | | 4.5.7
CVE-2015-1038 | y
CVE-2016-2334 | | 16.00
CVE-2016-2335 | | 15.05
CVE-2016-7804 | | | windows-only
CVE-2016-9296 | y
CVE-2017-17969 | y
CVE-2018-5996 | y
CVE-2018-10115 | y
CVE-2018-10172 | | | windows-only

**Edit**: I just found [this](https://cve.mitre.org/cgi-bin/cvekey.cgi?keyword=7zip) list, which contains several others. I haven't yet found any patches for them, although I also don't know if they're relevant.
