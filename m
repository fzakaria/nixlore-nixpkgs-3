From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME breaks in 17.03 stable
Date: Sat, 01 Apr 2017 12:12:03 +0000
Message-ID: <24529.c290916407@nixpkgs.nixlore.dev>
In-Reply-To: <24529@nixpkgs.nixlore.dev>
References: <24529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24529#issuecomment-290916407
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't figured out yet where that gets set to nginx

I think it's [here in `nginx/default.nix`](https://github.com/NixOS/nixpkgs/blob/0c041520/nixos/modules/services/web-servers/nginx/default.nix#L439):

```nix
        acmePairs = map (vhostConfig: { name = vhostConfig.serverName; value = {
        user = cfg.user;
```

where `cfg.user` is from above:

```nix
      user = mkOption {
        type = types.str;
        default = "nginx";
        description = "User account under which nginx runs.";
      };
```
