From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/httpd: fix broken PHP extensions
Date: Thu, 16 Apr 2020 23:48:53 +0000
Message-ID: <85402.c614954411@nixpkgs.nixlore.dev>
In-Reply-To: <85402@nixpkgs.nixlore.dev>
References: <85402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85402#issuecomment-614954411
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar why is this override not required? What happens when I have this configuration:
```
services.httpd.package = myCustomApacheHttpd;
services.httpd.phpPackage = myCustomPHP;
```

Since `php` requires `apacheHttpd` the override kinda looks necessary to me... : thinking: Can you please explain what part I have overlooked? Sorry if this is really obvious and I'm just not getting it.
