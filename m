From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Port switch-to-configuration script to Python
Date: Sun, 14 Oct 2018 20:17:31 +0000
Message-ID: <48378.rc225007190@nixpkgs.nixlore.dev>
In-Reply-To: <48378.patch.40c866e763e3@nixpkgs.nixlore.dev>
References: <48378@nixpkgs.nixlore.dev> <48378.patch.40c866e763e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48378#discussion_r225007190
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.py b/nixos/modules/system/activation/switch-to-configuration.py
> @@ -0,0 +1,611 @@
> [...]
> +    args = ["@systemd@/bin/loginctl", "list-users", "--no-legend"]
> +    active_users = subprocess.check_output(args).split('\n')
> +    for f in active_users:
> +        m = re.match(r"^\s*(?P<qid>\d+)\s+(?P<user>\S+)", f)
> +        if m is None:
> +            continue
> +        uid = m.group(1)
> +        user = m.group(2)

Since you already use named captures above, you can use them here as well:

uid = m.group("uid")
user = m.group("user")
