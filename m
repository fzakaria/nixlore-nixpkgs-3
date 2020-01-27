From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Introduce NixOPS plugin structure
Date: Mon, 27 Jan 2020 20:56:41 +0000
Message-ID: <72266.c578948719@nixpkgs.nixlore.dev>
In-Reply-To: <72266@nixpkgs.nixlore.dev>
References: <72266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72266#issuecomment-578948719
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be better to follow the same API model as python.withPackages / terraform.withPlugins etc:

```
nixops.withPlugins (nixopsPlugins: with nixopsPlugins; [ plugin1 plugin2 ]);
```

Terraform has an additionally very useful `terraformFull` which has all the nixpkgs-defined Terraform plugins included.
