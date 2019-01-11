From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pygobject3 introspection typelib not found
Date: Fri, 11 Jan 2019 09:09:29 +0000
Message-ID: <45662.c453442054@nixpkgs.nixlore.dev>
In-Reply-To: <45662@nixpkgs.nixlore.dev>
References: <45662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45662#issuecomment-453442054
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup. If it is just a program, adding `wrapGAppsHook` to `nativeBuildInputs` is the thing to do. If it is a library, either the dependents will need to be wrapped, or the library patched like the extensions.
