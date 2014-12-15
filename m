From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Create service abstraction layer (proposal, prototype)
Date: Mon, 15 Dec 2014 00:15:11 +0000
Message-ID: <5246.c66937028@nixpkgs.nixlore.dev>
In-Reply-To: <5246@nixpkgs.nixlore.dev>
References: <5246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5246#issuecomment-66937028
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having an abstraction layer for services is a good thing, as this brings more competition between multiple systems and reduce the cost for changing from one to the other without as much burden as other distributions (\* -> systemd).

The current prototype is not yet satisfying from my point of view.  One of the issue I see is that the MongoDB module is no longer 1 module, but 2 modules.  One defined as part of "sal", and the other defined as part of NixOS.

The one defined in "sal" contains most of the logic for starting a service, but none of the logic for making it secure when we are capable of expressing the need of a new user associated with the service.  The user name is not always something which appear last in a configuration, and as such I do not think it should be a second citizen option.

The other part are the systemd option definitions, why do they have to be out-side the first MongoDB module? I guess I should put mock-up system as part of the module logic … and not as part of any mock-up module.
