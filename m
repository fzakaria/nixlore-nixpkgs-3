From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pgloader was removed without replacement
Date: Fri, 09 Nov 2018 12:10:27 +0000
Message-ID: <49478.c437341683@nixpkgs.nixlore.dev>
In-Reply-To: <49478@nixpkgs.nixlore.dev>
References: <49478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49478#issuecomment-437341683
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c I am trying to work out how to get pgloader into NixOS again.
Currently (master) my derivation does not work because the created `bundle` w/ all quicklisp dependencies contains a library that uses an internal api of sbcl that was removed/changed in 1.4.11. 

You can follow the discussion here:

https://github.com/dimitri/pgloader/issues/832#issuecomment-436645680

From my current point of view, I will wait for the release of 3.6.1 and use the bundle as
I did not manage to create a `fixedOutputHash` derivation for the dependencies (I even wrote a custom Make step!) that is reproducible.
