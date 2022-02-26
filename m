From: "Vskilet" <Vskilet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Sat, 26 Feb 2022 09:11:17 +0000
Message-ID: <59211.c1051877379@nixpkgs.nixlore.dev>
In-Reply-To: <59211@nixpkgs.nixlore.dev>
References: <59211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59211#issuecomment-1051877379
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > problem of rights on the folder generate
> > 
> > I've reread that thread and I cannot find an explanation of the permission issue you're having. Can you clarify? I suppose you mean that you can't get systemd to generate a folder that belongs to the dynamic user, _yet_ is readable by `matrix-synapse` so it can be included?
> 
> I think that is what @Vskilet meant yes. Had a stab at this, unfortunately this doesn't work, not sure why not..
> 
> ```nix
>     systemd.services.mautrix-whatsapp.serviceConfig.DynamicUser = true;
> 
>     services.matrix-synapse.app_service_config_files = [ registrationFile ];
> 
>     systemd.services.matrix-synapse.serviceConfig = {
>       TemporaryFileSystem = [ "${dataDir}/:ro" ];
>       BindReadOnlyPaths = [ registrationFile ];
>     };
> ```

Yes exactly.
For now I personally switch back to normal user/group
