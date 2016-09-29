From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: NixOS:Properties
Date: Thu, 29 Sep 2016 10:07:12 +0000
Message-ID: <13334.c250424831@nixpkgs.nixlore.dev>
In-Reply-To: <13334@nixpkgs.nixlore.dev>
References: <13334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13334#issuecomment-250424831
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what we would need to add is:
- mkNotdef: Invalidate a definition. Any attribute which has this value is considered as not defined in the current module.
- mkThenElse { thenPart = definitions; elsePart = definitions; }: Create two different evaluations based on the result of all previous mkIf conditions.
- mkAlways: Ignore all previous mkIf conditions.
- mkOverrideTemplate priority template definitions: Set a priority level to all definitions which are enumerated inside the template. Only definitions with the lower priority level are kept. The default priority level is 100. An empty template is considered as all definitions.
- mkDefaultValue definitions: A shortcut notation to define default values (priority level of 1000) inside the configuration. This is extremely useful to avoid references to properties inside the user configuration while overriding the default value of the option. Any option define without this property will take precedence over it.
- mkOrder rank definitions: Add a rank value to definitions. This is useful for options where some dependences between definitions exist. A lower rank will add the definitions among the first definitions. The default rank is 100.
- mkHeader definitions: A shortcut notation to define a rank of 10 with mkOrder.
- mkFooter definitions: A shortcut notation to define a rank of 1000 with mkOrder.
