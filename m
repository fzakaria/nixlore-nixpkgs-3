From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stack-1.6.3 needs unliftio-0.2.1.0
Date: Wed, 27 Dec 2017 05:50:04 +0000
Message-ID: <33097.c354056806@nixpkgs.nixlore.dev>
In-Reply-To: <33097@nixpkgs.nixlore.dev>
References: <33097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33097#issuecomment-354056806
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the override that needs to be applied:

        unliftio = callPackage
          ({ mkDerivation, async, base, deepseq, directory, filepath
           , transformers, unix, unliftio-core
           }:
           mkDerivation {
             pname = "unliftio";
             version = "0.2.1.0";
             sha256 = "09i17ajszvr1cm4x31k157mlfinxsmrmkxmjsmlvsxvch58m2lgi";
             libraryHaskellDepends = [
               async base deepseq directory filepath transformers unix
               unliftio-core
             ];
             homepage = "https://github.com/fpco/unliftio/tree/master/unliftio#readme";
             description = "The MonadUnliftIO typeclass for unlifting monads to IO (batteries included)";
             license = stdenv.lib.licenses.mit;
           }) {};

But I haven't been able to figure out where to put it.
