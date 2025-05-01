From: "ODAncona" <ODAncona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubernetes support is missing some documentation
Date: Thu, 01 May 2025 17:33:14 +0000
Message-ID: <39327.c2845324908@nixpkgs.nixlore.dev>
In-Reply-To: <39327@nixpkgs.nixlore.dev>
References: <39327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39327#issuecomment-2845324908
X-GitHub-Login: ODAncona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp thank you for your support this is really useful 😃 I can now connect with community in GitHub !

I finally found a well [written doc here](https://www.youtube.com/watch?v=dQw4w9WgXcQ).

I managed to found a workaround using `avahi` and set your hostname instead of the IP:

```nix
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    publish = {
      enable = true;
      addresses = true;
      domain = true;
      workstation = true;
    };
  };
```

control plane:
```nix
let
  apiserverHost = "k8s-master.local";
in
{

  # Packages
  environment.systemPackages = with pkgs; [
    kompose
    kubernetes
    # ethtool
    # containerd
    # cri-tools
    # conntrack-tools
  ];

  networking.hostName = apiserverHost;
  services.kubernetes.masterAddress = apiserverHost;
  services.kubernetes.apiserverAddress = "https://${apiserverHost}:6443";
```

Nix just don't love the `.` in the address

```nix
       error: A definition for option `networking.hostName' is not of type `string matching the pattern ^$|^[[:alnum:]]([[:alnum:]_-]{0,61}[[:alnum:]])?$'. Definition values:
       - In `/nix/store/awpp2khiqgx8hvw0zd95qihg8kxvz9hr-source/scheduler_benchmark/nix/modules/kubernetes/master.nix': "k8s-master.local"
```

Nevertheless, I still have no clue how it's supposed to be working properly.

Someone once told me: nix files are the documentation.

Let's agree to disagree on this.

Technical documentation should follow good practice such as [diataxis](https://diataxis.fr)

Otherwise, the learning path will be slowed down for every crafters.

As I am in this simple examples. It's always easy when you know. I just hope someone that already did it could relate or write it anywhere.
