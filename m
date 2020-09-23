From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update-users-groups.pl: use atomic write_file
Date: Wed, 23 Sep 2020 07:03:43 +0000
Message-ID: <82755.rc493243420@nixpkgs.nixlore.dev>
In-Reply-To: <82755.patch.d304353abe21@nixpkgs.nixlore.dev>
References: <82755@nixpkgs.nixlore.dev> <82755.patch.d304353abe21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82755#discussion_r493243420
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
> @@ -16,7 +16,7 @@
>  
>  sub updateFile {
>      my ($path, $contents, $perms) = @_;
> -    write_file("$path.tmp", { binmode => ':utf8', perms => $perms // 0644 }, $contents);
> +    write_file("$path.tmp", { binmode => ':utf8', perms => $perms // 0644, atomic => 1 }, $contents);
>      rename("$path.tmp", $path) or die;

If we use this flag I don't see a point of having an additional rename step, which was also meant to make the write atomic-ish (no really so when we have multiple writers).

```suggestion
    write_file("$path", { binmode => ':utf8', perms => $perms // 0644, atomic => 1 }, $contents) or die;
```

 Please also check if `write_file or die` is correct here. I assume so but than we have perl which is full of ways to shoot yourself in the foot.
