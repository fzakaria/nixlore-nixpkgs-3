From: "boxofrox" <boxofrox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [18.03] Apache fails to start: httpd-pre-start invalid user
Date: Tue, 01 May 2018 22:34:34 +0000
Message-ID: <39838.c385810608@nixpkgs.nixlore.dev>
In-Reply-To: <39838@nixpkgs.nixlore.dev>
References: <39838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39838#issuecomment-385810608
X-GitHub-Login: boxofrox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a mistake on my part.  I'm trying to run apache as user:group `container:container`, but forgot to create those IDs inside the container.

```nix
{
  containers.www1 = {
    config = { config, pkgs, ... }: {
      users = {
        extraUsers.container.uid = 9999;
        extraGroups.container.gid = 9999;
      };
    };
  };
}
```

That solved the problem with starting Apache.

The `chown user.group` syntax isn't documented in `man chown`, so when I saw the error mention "invalid user", I thought it was looking for a user named `root.container`.  Turns out, `chown user.group path` runs fine if both the user and group exist.

Sorry for the noise.
