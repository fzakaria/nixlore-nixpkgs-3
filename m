From: "bencef" <bencef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alsa-lib looking for plugin .so in the wong derivation
Date: Sat, 16 Mar 2019 11:39:40 +0000
Message-ID: <6860.c473522777@nixpkgs.nixlore.dev>
In-Reply-To: <6860@nixpkgs.nixlore.dev>
References: <6860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6860#issuecomment-473522777
X-GitHub-Login: bencef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow.  Thanks for the tip

On Mon, Mar 11, 2019 at 4:39 AM gnidorah <notifications@github.com> wrote:

> I've found a workaround in Guix manual
> https://www.gnu.org/software/guix/manual/en/html_node/Sound-Services.html
>
>    1. Install alsaPlugins
>    2. Add the following lines to ~/.asoundrc or sound.extraConfig
>
> pcm_type.jack {
>   lib "/run/current-system/sw/lib/alsa-lib/libasound_module_pcm_jack.so"
> }
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/6860#issuecomment-471394001>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AJlTfbjGfga-ChQG6fuUNNIJjW-x2Yvaks5vVc_bgaJpZM4DwMUW>
> .
>
