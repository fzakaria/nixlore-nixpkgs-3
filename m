From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashplayer: 11.2.202.632 -> 11.2.202.635
Date: Tue, 13 Sep 2016 16:13:38 +0000
Message-ID: <18562.c246736068@nixpkgs.nixlore.dev>
In-Reply-To: <18562@nixpkgs.nixlore.dev>
References: <18562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18562#issuecomment-246736068
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@taku0 This is the security fix this update fixes: https://helpx.adobe.com/security/products/flash-player/apsb16-29.html

And yes, it needs backporting:

```

Vulnerability Details

    These updates resolve an integer overflow vulnerability that could lead to code execution (CVE-2016-4287). 
    These updates resolve use-after-free vulnerabilities that could lead to code execution (CVE-2016-4272, CVE-2016-4279, CVE-2016-6921, CVE-2016-6923, CVE-2016-6925, CVE-2016-6926, CVE-2016-6927, CVE-2016-6929, CVE-2016-6930, CVE-2016-6931, CVE-2016-6932). 
    These updates resolve security bypass vulnerabilities that could lead to information disclosure (CVE-2016-4271, CVE-2016-4277, CVE-2016-4278). 
    These updates resolve memory corruption vulnerabilities that could lead to code execution (CVE-2016-4182, CVE-2016-4237, CVE-2016-4238, CVE-2016-4274, CVE-2016-4275, CVE-2016-4276, CVE-2016-4280, CVE-2016-4281, CVE-2016-4282, CVE-2016-4283, CVE-2016-4284, CVE-2016-4285, CVE-2016-6922, CVE-2016-6924).
```

As a rule of thumb, every flashplayer  release is a critical security release since Adobe is only maintaining the linux 11.x branch for security issues.
