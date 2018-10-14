From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Port switch-to-configuration script to Python
Date: Sun, 14 Oct 2018 07:36:47 +0000
Message-ID: <48378.rc224982869@nixpkgs.nixlore.dev>
In-Reply-To: <48378.patch.40c866e763e3@nixpkgs.nixlore.dev>
References: <48378@nixpkgs.nixlore.dev> <48378.patch.40c866e763e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48378#discussion_r224982869
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.py b/nixos/modules/system/activation/switch-to-configuration.py
> @@ -0,0 +1,604 @@
> [...]
> +            prevUnitFile = "/etc/systemd/system/%s" % base_unit
> +            newUnitFile = "%s/etc/systemd/system/%s" % (out, base_unit)
> +
> +        base_name = re.sub(r"\.[a-z]*$", "", base_unit)
> +        prev_exists = os.path.exists(prev_unit_file)
> +        new_exists = os.path.exists(new_unit_file)
> +        if prev_exists and state['state'] in ['active', 'activating']:
> +            if (not new_exists) or os.path.abspath(new_unit_file) == "/dev/null":

too much nested. Split up in functions.
