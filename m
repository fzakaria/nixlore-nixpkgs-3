From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FUSE fs types don't work with systemd mount units
Date: Fri, 23 Feb 2018 15:19:03 +0000
Message-ID: <21748.c368038094@nixpkgs.nixlore.dev>
In-Reply-To: <21748@nixpkgs.nixlore.dev>
References: <21748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21748#issuecomment-368038094
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It indeed works. My setup:
```
  systemd.mounts = [
    {
      what = "username@hostname:/";
      where = "/home/freddy/workspace";
      type = "fuse.sshfs";
      options = "identityfile=/home/freddy/.ssh/id_rsa,allow_other";
      wantedBy = [ "multi-user.target" ];
    }
  ];
```
```
