From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Overlays: allow overlays to be specified as a file
Date: Wed, 24 Jan 2018 11:26:43 +0000
Message-ID: <28228.c360101893@nixpkgs.nixlore.dev>
In-Reply-To: <28228@nixpkgs.nixlore.dev>
References: <28228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28228#issuecomment-360101893
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - Overlay: function with `self: super:`

~~I would like to see this in. Typically, my expressions are pure; that is, I fetch a version of Nixpkgs with `fetchTarball` and a hash, and when I want to modify Nixpkgs I want to provide an overlay, but not necessarily as a different file. Therefore, I think it should be possible to just pass in a `self: super:` directly as well.~~

Nevermind, the documentation is confusing. When passing directly one needs to pass in the functions, not the files.
