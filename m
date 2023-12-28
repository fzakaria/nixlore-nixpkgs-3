From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Permission denied when mounting Android device
Date: Thu, 28 Dec 2023 14:07:52 +0000
Message-ID: <65626.c1871209280@nixpkgs.nixlore.dev>
In-Reply-To: <65626@nixpkgs.nixlore.dev>
References: <65626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65626#issuecomment-1871209280
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am facing a similar issue, even using the following configuration:
```nix
{
  environment.systemPackages = with pkgs; [
    jmtpfs
  ];

  programs = {
    fuse.userAllowOther = true;
  };

  users.groups.fuse = {};
  users.users.${user} = {
    extraGroups = [ "fuse" "wheel" ];
  };
}
```
