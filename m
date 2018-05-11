From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Fix taffybar
Date: Fri, 11 May 2018 11:52:32 +0000
Message-ID: <40186.c388342105@nixpkgs.nixlore.dev>
In-Reply-To: <40186@nixpkgs.nixlore.dev>
References: <40186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40186#issuecomment-388342105
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I understand - the problem is that this limit is being hit inside GCC itself where we have no control over usage of response files (which get overall size under the limit). I thought of clearing environment variables to get over this limit but that feels too hacky and may lead to subtle errors if we clear NIX_*.

On May 11, 2018 2:48:56 PM GMT+03:00, Sarah Brofeldt <notifications@github.com> wrote:
>@abbradar fwiw, that error message can be a little misleading, if you
>didn't know: Everything in the environment is counted _as well_ as the
>command line arguments. If the content of variables were just stuck in
>response files but the variables themselves never cleared, they still
>count towards the limit.
>
>--
>You are receiving this because you were mentioned.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/40186#issuecomment-388341345

--
Nikolay.
