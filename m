From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP gnomeExtensions.text-translator: init at unstable-2020-02-25
Date: Sun, 22 Mar 2020 14:21:54 +0000
Message-ID: <81079.c602208109@nixpkgs.nixlore.dev>
In-Reply-To: <81079@nixpkgs.nixlore.dev>
References: <81079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81079#issuecomment-602208109
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our 3.34 package had clutter unnecessarily in dependencies so it probably leaked to the extension. With 3.36, we no longer do that since Mutter has used its own internal Clutter fork for ages but that one probably might not be available to Shell extensions. So it will probably require the gi repository hack as described above.
