From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki: upgrade to latest release
Date: Tue, 28 Jul 2020 20:40:15 +0000
Message-ID: <78449.c665271253@nixpkgs.nixlore.dev>
In-Reply-To: <78449@nixpkgs.nixlore.dev>
References: <78449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78449#issuecomment-665271253
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Speaking of which, can I somehow get Rust to tell me which path it's
getting "Permission denied" on? By default it only prints a cryptic error
message that is incredibly unhelpful.

Unfortunately not by default, the `std::io::Error` cannot allocate anything
on the heap, so it is not allowed to allocate a `PathBuf`. If users want to
have better error messages, they have to wrap std::io::Error for these
cases.

On Tue, Jul 21, 2020 at 9:08 PM Atemu <notifications@github.com> wrote:

> Speaking of which, can I somehow get Rust to tell me which path it's
> getting "Permission denied" on? By default it only prints a cryptic error
> message that is incredibly unhelpful.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/78449#issuecomment-662051753>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAYB5ZVOAIVV4DFN45Y2FC3R4XRRLANCNFSM4KLNTASA>
> .
>
