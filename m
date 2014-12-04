From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: add a version of curl which knows where to find ca-bundle.crt
Date: Thu, 04 Dec 2014 18:10:58 +0000
Message-ID: <5182.c65675799@nixpkgs.nixlore.dev>
In-Reply-To: <5182@nixpkgs.nixlore.dev>
References: <5182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5182#issuecomment-65675799
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixPkgs is not super supported really. NixOS manages all the needed
environment variables to make things work, but there are no provisions for
user environment management (Although NixUP and nix-rehash are trying).

When using NixPkgs, you should make sure your user shell sets SSL_CERT_FILE
(to e.g. ~/.nix-profile/etc/ssl/certs/ca-bundle.crt) and that should work
with everything in NixPkgs. Curl that ships with your distribution should
pick it up from the global dir your distribution configured.

On Thu Dec 04 2014 at 6:58:09 PM Sergey Mironov notifications@github.com
wrote:

> One possible problem I see here derives from the fact that we may need to
> call curl from another application to download things via SSL (this is
> exactly my case). We certainly can execvpe() it to modify the environment,
> but in this case we would have to complicate application's setup. At
> configure stage, we probably would have to 1) detect if target system's
> curl provides ca-bundle or not; 2) If not, detect the _real_ location of
> the file and pass it via SSL_CERT_FILE.
> Here comes the question, how do other distros do? I'm not sure, but I
> think they provide full version of curl. IMHO NixOS should at least offer
> such option too.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/5182#issuecomment-65673748.
