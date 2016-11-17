From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: kubernetes update package and module
Date: Thu, 17 Nov 2016 18:59:58 +0000
Message-ID: <19023.c261336441@nixpkgs.nixlore.dev>
In-Reply-To: <19023@nixpkgs.nixlore.dev>
References: <19023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19023#issuecomment-261336441
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, if that would work, kubenet ignores cni-bin-dir.

On Thu, Nov 17, 2016, 7:39 PM Pascal Bach notifications@github.com wrote:

> ## _@bachp_ commented on this pull request.
>
> In nixos/modules/services/cluster/kubernetes.nix
> https://github.com/NixOS/nixpkgs/pull/19023#pullrequestreview-9088587:
>
> > @@ -416,50 +593,118 @@ in {
> >    ###### implementation
>
>    config = mkMerge [
> -    (mkIf cfg.kubelet.enable {
> -      systemd.services.kubelet = {
> -        description = "Kubernetes Kubelet Service";
> -        wantedBy = [ "multi-user.target" ];
> -        after = [ "network.target" "docker.service" "kube-apiserver.service" ];
> -        path = with pkgs; [ gitMinimal openssh docker utillinux iproute ethtool thin-provisioning-tools iptables ];
> -        preStart = ''
> -          docker load < ${infraContainer}
> -          rm /opt/cni/bin/\* || true
>
> This looks like a hack, wouldn't it be better to set --cni-bin-dir to
> some location containing the plugins? Not sure what's best practice here
> tough.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/19023#pullrequestreview-9088587,
> or mute the thread
> https://github.com/notifications/unsubscribe-auth/AAjvS6MfKBqgOTYC4wsENWKEMEqCh6a7ks5q_J9agaJpZM4KIRK9
> .
