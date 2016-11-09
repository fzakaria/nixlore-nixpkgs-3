From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: newgrp in nix-shell gives "setgid: Operation not permitted"
Date: Wed, 09 Nov 2016 22:20:01 +0000
Message-ID: <20262.c259543398@nixpkgs.nixlore.dev>
In-Reply-To: <20262@nixpkgs.nixlore.dev>
References: <20262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20262#issuecomment-259543398
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that seems expected to not to work. `newgrp` seems to need setuid, and setuid binaries cannot exist in the store; the setuid wrapper indirection must be used.
