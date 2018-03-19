From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dnsdist: init module
Date: Mon, 19 Mar 2018 01:04:49 +0000
Message-ID: <37289.c374073746@nixpkgs.nixlore.dev>
In-Reply-To: <37289@nixpkgs.nixlore.dev>
References: <37289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37289#issuecomment-374073746
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll test that and update pr tomorrow. Should I make that suggestion for
upstream unit as well? They don't set uid or gid in upstream.

Thanks,
Sam

On Sun, Mar 18, 2018, 04:42 Jörg Thalheim <notifications@github.com> wrote:

> *@Mic92* commented on this pull request.
> ------------------------------
>
> In nixos/modules/services/networking/dnsdist.nix
> <https://github.com/NixOS/nixpkgs/pull/37289#discussion_r175281425>:
>
> > +  };
> +
> +  config = mkIf config.services.dnsdist.enable {
> +    systemd.services.dnsdist = {
> +      description = "dnsdist load balancer";
> +      wantedBy = [ "multi-user.target" ];
> +      after = ["network.target"];
> +
> +      serviceConfig = {
> +        Restart="on-failure";
> +        RestartSec="1";
> +        StartLimitInterval="0";
> +        PrivateTmp=true;
> +        PrivateDevices=true;
> +        CapabilityBoundingSet="CAP_NET_BIND_SERVICE CAP_SETGID CAP_SETUID";
> +        ExecStart = "${pkgs.dnsdist}/bin/dnsdist --uid=nobody --gid=nogroup --supervised --disable-syslog --config ${configFile}";
>
> Can you look into systemd's DynamicUser instead of nobody? If we run
> every service as nobody the user separation is undermined.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/37289#pullrequestreview-104789706>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAnvxQqKpcAB25bZSSrjvmhfmfjYn5Yvks5tfh4JgaJpZM4SvBUg>
> .
>
