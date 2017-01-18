From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchBower: fold arg in all-packages into the nix file
Date: Wed, 18 Jan 2017 21:02:34 +0000
Message-ID: <21906.c273600790@nixpkgs.nixlore.dev>
In-Reply-To: <21906@nixpkgs.nixlore.dev>
References: <21906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21906#issuecomment-273600790
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. I have checked that both are used extensively.

```
$ ag buildinput | ag '\[.*packages' | wc -l
139
$ ag inherit | ag 'packages\)' | wc -l
206
```

With `.*Packages\.packagename` in `inherit` being used 1.5x more often.
