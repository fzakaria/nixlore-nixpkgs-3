From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support sensible NixOS-on-EC2 startup from userdata
Date: Tue, 24 Mar 2015 23:10:21 +0000
Message-ID: <6662.c85734629@nixpkgs.nixlore.dev>
In-Reply-To: <6662@nixpkgs.nixlore.dev>
References: <6662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6662#issuecomment-85734629
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the scheme I currently have:

`configuration.nix` is a modified `amazon-config.nix`:

``` nix
{
  imports = [ "amazon-image.nix" "/etc/nixos/amazon-init.nix" ];
}
```

and `ec2-data.nix` changes its interpretation of user data to write it out to `/etc/nixos/amazon-init.nix` and call `nixos-rebuild switch`. Since the service is a one-shot persistent unit, it should only happen during first boot (like the current `ec2-data` behavior). If I switch to `postBootcommands`, I'd emulate the "one-shot" behavior with a touched file or similar.

> When exactly should these changes happen? At activation time, at boot time? If at activation time, this will break nixos-rebuild test, since that activates the new config and is supposed to not permanently switch, yet you'll run nixos-rebuild switch and the new config will be activated permanently.

I'm not sure I understand. Following most distro user-data conventions, the script is supposed to run during first boot only and I just want it to behave as if I'd just typed in `nixos-rebuild switch` by hand. Subsequent calls to `nixos-rebuild` in the running system can do what they want.

> At the very least, that will break nixops

The plan was to adjust how nixops works (since I can subsume the current behavior) or just fork the images so I can use autoscaling AMIs myself.
