From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs module: Clean up platform options
Date: Sun, 08 Apr 2018 14:12:44 +0000
Message-ID: <38485.c379553672@nixpkgs.nixlore.dev>
In-Reply-To: <38485@nixpkgs.nixlore.dev>
References: <38485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38485#issuecomment-379553672
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Dezgeg Ok fair point with `uname`, I didn't know that's what we were following. I'll go add those other x86 ones to the parser for consistency.

Say we leave `system`. "most people" may not care but some absolutely do so we still need to expose `localSystem`. What about top level `platform`? It's not even exposed on NixOS. Should it also continue to be exposed on nixpkgs or is it obscure enough that people can migrate to `localSystem.platform`? Finally if `foo` and `localSystem.foo` are both defined, who wins?

I guess I'll relent and abandon plans to get rid of `system`, but I'd really hope we can at least get rid of `platform`. Having too many ways to do things complicates code and leaves the more advanced way less discoverable.
