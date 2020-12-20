From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide middle-ground overlay between pkgsMusl and pkgsStatic
Date: Sun, 20 Dec 2020 20:33:42 +0000
Message-ID: <61575.c748667266@nixpkgs.nixlore.dev>
In-Reply-To: <61575@nixpkgs.nixlore.dev>
References: <61575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-748667266
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to see a better definition of what the in-between state *means*.

As I see see it, there are two things going on:

 - What am I consuming .so or .a
 - What am I producing .a, .so with some static linking, .so with no static linking

In particular this is *not* a libraries vs executables distinction.

Those two choices are almost orthogonal, except:

 - Can't statically link if only SOs are provided.
 - Can't make SO without dynamic linker and other spooky requirements.

I am quite tempted to say for the first one that we should always produce .so and .a, putting .a in a separate output and making stdenv smart enough to make it not suck. Related I hope we can handle windows DLLs better, with their separate `.dll.a` or `.lib` shims. However, I think it makes much more sense to do this after we have CA derivations everywhere, because then it's very easy to switch between static, shared, or both, without the "both" case changing hashes vs the other options.
