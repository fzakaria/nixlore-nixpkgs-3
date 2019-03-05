From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thinkfan: add option for libatasmart support
Date: Tue, 05 Mar 2019 10:45:06 +0000
Message-ID: <55142.c469633069@nixpkgs.nixlore.dev>
In-Reply-To: <55142@nixpkgs.nixlore.dev>
References: <55142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55142#issuecomment-469633069
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar It adds an extra dependency and is also disabled by default by thinkfan itself. Furthermore the official readme states:

```
   USE_ATASMART:BOOL (default: OFF)
       Enable libatasmart to read temperatures directly from hard disks. Use
       this only when you really need it, since libatasmart is unreasonably
       CPU-intensive.
``` 
As I did not have the time to find out, if that CPU penalty is triggered by compiling in SMART support or only if also using it, I opted to make the feature optional.
