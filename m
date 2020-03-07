From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: add settings and configFile option
Date: Sat, 07 Mar 2020 12:33:01 +0000
Message-ID: <81940.c596083565@nixpkgs.nixlore.dev>
In-Reply-To: <81940@nixpkgs.nixlore.dev>
References: <81940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81940#issuecomment-596083565
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin thank you for your feedback and testing! You are always so reliable :smile: 

> Not working this configuration:
> 
> ```
>     ...
>     mysqldump = {
>       quick;
>       max_allowed_packet = "16M";
>     };
>     ...
> ```

I'm under the impression this is a shorthand syntax for what should be written as:
```
mysqldump = {
  quick = true;
  max_allowed_packet = "16M";
};
```

> if use package mariadb.server builded `withoutClient = true;` error:
> 
> ```
> 2mcwly6c6yz8rf70ikz7zjjf278g2gfi-mysql-setup[96574]: /nix/store/2mcwly6c6yz8rf70ikz7zjjf278g2gfi-mysql-setup: line 30: /nix/store/9zjrpl0blyi7rzlzsd2nx4pjjacgpybx-mariadb-server-10.3.22/bin/mysql: No such file or directory
> ```
> 

Can you please provide `/nix/store/2mcwly6c6yz8rf70ikz7zjjf278g2gfi-mysql-setup`?

@Izorkin it is very true that RFC42 doesn't let you hand craft beautiful configuration files which is disappointing to you. I don't know how to address this. I think you should mention this in https://github.com/NixOS/rfcs/pull/42 for a discussion point. Any comment @Infinisil?
