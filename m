From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enable /etc/rc.local compatibility via systemd
Date: Mon, 19 Jan 2015 13:28:40 +0000
Message-ID: <5848.c70491890@nixpkgs.nixlore.dev>
In-Reply-To: <5848@nixpkgs.nixlore.dev>
References: <5848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5848#issuecomment-70491890
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-1: from me as well. This option will confuse new users into thinking this might be the place to get something done. 

@arno01 Yes, there are lots of options that you don't use, but these options are safe to use and are mostly the preferred way to go if you want the thing they describe. This option you are proposing would just serve 1 user, while most others agree there are a lot of drawbacks and no advantages, with the risk that other users use it in their ignorance.

How about using a simple function in your `configuration.nix` so you can use

```
let rcLocal = script: {
  description = "rc.local command";
  wantedBy = [ "multi-user.target" ];
  after = [ "network.target" ];
  serviceConfig = {
    inherit script;
    Type = "oneshot";
    RemainAfterExit = true;
  };
};
in
{ systemd.services = {
    local-foo = rcLocal ''
      if [ -e /proc/sys/foofoo ]; then
        foo bar > /proc/sys/...
      fi
    '';

    local-bar = rcLocal "bar -v";
    local-baz = rcLocal "baz -t /dev/sda";
  };
}
```

This would have the added benefit that you have a success/fail status per item, proper restart/rebuild handling and traceable logging.

The whole issue has nothing to do with `systemd` in my opinon. It's about using the power of nixos to "programmatically" describe a system. That means that things that would be tedious (repetitive/error-prone) to do properly in other distro's, are easy with nix. We don't _want_ to emulate other distro's behaviour so people feel _right at home_ without any learning curve. NixOS fixes/improves many things and it _will_ take some time to learn how to wield that extra power. 

As a last point, as @peti already said, please do not close this PR just to open a new, similar one. Just update this one, otherwise the conversation becomes hard to follow.
