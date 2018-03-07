From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: setuid-wrapper: simplify readlink logic
Date: Wed, 07 Mar 2018 15:25:33 +0000
Message-ID: <35893.rc172878093@nixpkgs.nixlore.dev>
In-Reply-To: <35893.rc172877088@nixpkgs.nixlore.dev>
References: <35893@nixpkgs.nixlore.dev> <35893.rc172877088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35893#discussion_r172878093
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/wrapper.c b/nixos/modules/security/wrappers/wrapper.c
> @@ -161,22 +162,25 @@ static int make_caps_ambient(const char *selfPath)
> [...]
>  int main(int argc, char * * argv)
>  {
> -    // I *think* it's safe to assume that a path from a symbolic link
> -    // should safely fit within the PATH_MAX system limit. Though I'm
> -    // not positive it's safe...
> -    char selfPath[PATH_MAX];
> -    int selfPathSize = readlink("/proc/self/exe", selfPath, sizeof(selfPath));
> +    int selfExe = open("/proc/self/exe", O_PATH | O_CLOEXEC | O_NOFOLLOW);

From `open(2)`, the section on `O_PATH`

> If pathname is a symbolic link and the O_NOFOLLOW flag is  also  specified, then  the  call  returns  a file descriptor referring to the symbolic link.
