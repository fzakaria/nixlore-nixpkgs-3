From: "axelsimon" <axelsimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/music-assistant: document how to provide service credentials
Date: Sun, 20 Dec 2026 14:26:25 +0000
Message-ID: <564869.c7888420165@nixpkgs.nixlore.dev>
In-Reply-To: <564869@nixpkgs.nixlore.dev>
References: <564869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564869#issuecomment-7888420165
X-GitHub-Login: axelsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I talked with upstream on Discord and this is what they said regarding `app_secrets.json`:
>
> > The keys aren’t Apache-2.0, and they aren’t redistributable. They’re registered to the Music Assistant project and only licensed for our official builds (the container image, the python wheel and the Home Assistant app), so please treat them as unfree and don’t ship them. Builds from source can use their own keys through `MASS_APP_VAR_<NAME>` environment variables, or a JSON file that `MASS_APP_VARS_FILE` points to. Some services can’t be used that way (Qobuz, Tidal), and Spotify limits apps people register themselves.
> > We are brewing on a few ideas on how to fix this in the future but until then this is what it is.
> > What I can do at least is make a few changes to the code so Spotify can work with a custom key (although limited) and hide the providers that are missing a key.
>
> Full conversation: https://discord.com/channels/753947050995089438/1558435865645158440/1558528613995773953

Thanks for taking care of this and documenting the results, @diogotcorreia

I'm struggling to get the Qobuz music provider to work again, following this update, and I'm not sure what to make of
> Some services can’t be used that way (Qobuz, Tidal)

Does that just mean that neither setting `MASS_APP_VAR_QOBUZ_APP_ID` and `MASS_APP_VAR_QOBUZ_APP_SECRET` nor passing them through a `MASS_APP_VARS_FILE` will work and therefore there is no way to set this up? The Discord conversation (behind login, damn you Discord) doesn't provide extra info on this.
