From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clang-stdenv: move libstdcxxHook to cc-wrapper
Date: Tue, 24 Oct 2017 21:14:25 +0000
Message-ID: <29246.c339133708@nixpkgs.nixlore.dev>
In-Reply-To: <29246@nixpkgs.nixlore.dev>
References: <29246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29246#issuecomment-339133708
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected a problem I'm having in one of my local environments to this commit.

```
$ nix-shell -p gcc -p clang --command 'echo "int main() { return 0; }" | c++ -x c++ -'
g++: error: unrecognized command line option ‘-stdlib=libstdc++’; did you mean ‘-static-libstdc++’?
```

I only just started looking into it, but I thought I'd check if anyone had any thoughts.  I'm creating an environment with gcc for building, and clang for tooling.
