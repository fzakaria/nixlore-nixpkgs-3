From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNS: regular problems again (unknown/captive APs)
Date: Sat, 04 Jan 2020 16:36:13 +0000
Message-ID: <63754.c570799499@nixpkgs.nixlore.dev>
In-Reply-To: <63754@nixpkgs.nixlore.dev>
References: <63754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63754#issuecomment-570799499
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had an issue with DNS while traveling. First i fixed it by disabling automatic DNS and setting 1.1.1.1 and 1.0.0.1 as DNS (Cloudflare). After reading a comment by @teto here, i've set
```nix
{ # ...
  networking.resolvconf.dnsExtensionMechanism = false;
}
```
and now the issue is gone (with the automatic DNS).
