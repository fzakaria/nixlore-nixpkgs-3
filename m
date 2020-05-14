From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiality2, koboredux: init
Date: Thu, 14 May 2020 17:30:42 +0000
Message-ID: <85203.r412033250@nixpkgs.nixlore.dev>
In-Reply-To: <85203@nixpkgs.nixlore.dev>
References: <85203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85203#pullrequestreview-412033250
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Very neat! Everything looks good to me. I think I can trust you that you have tested the proprietary assets, though the offer is appreciated :)

One thing to consider: We could also default `useProprietaryAssets` to `true`. This would

- make sure the users are getting the experience the developer intended by default
- further encourage the business model, which indeed looks very fair

We could then add another attribute, `koboredux-free`, that disables the proprietary assets. It could also override `meta.description` appropriately to show the relation. The error message of `requireFile` could point people to the free version.

The biggest downside is that the unfree license could prevent people from even giving it a shot and seeing the error message. Those people would probably find the `-free` version the same way they would have found the unfree version though.

What do you think? I don't feel very strongly about this either way. If you prefer it the way it is now, I'll merge.

Reviewed-by: timokau <timokau@users.noreply.github.com>
