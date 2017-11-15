From: "DDR0" <DDR0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anura: init at 20171110
Date: Wed, 15 Nov 2017 17:20:46 +0000
Message-ID: <31511.c344664491@nixpkgs.nixlore.dev>
In-Reply-To: <31511@nixpkgs.nixlore.dev>
References: <31511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31511#issuecomment-344664491
X-GitHub-Login: DDR0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm only peripherally involved in Frogatto these days, so I'm somewhat posting in ignorance here. Could a simple soft link, like `ln -s /somewhere/else modules`, suffice? You wouldn't need to do any other linking, and nothing in the Anura package would need to change when a module is updated – as long as the module doesn't need a newer version of the engine. (As @teto said, a module is a just folder in the `modules` folder in Anura.)

Considerations:
I think Anura has some sort of auto-updater for the engine as well as the game files, but I don't know how it would work for NixOS. Or even if you'd want it to work. (Argentum Age often needs an engine no older than itself, while Frogatto is a lot more forgiving.)

If you would like to package the *stable* frogatto release, version 1.3, it will need an older version of the engine. The current version of Anura is not backwards-compatible that far. 

I'm not sure if the current development version of Frogatto is 100% playable at the moment. It might not load some levels.

-----

Thanks for taking the time to package Anura! :heart:
