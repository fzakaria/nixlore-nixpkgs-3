From: "richardlarocque" <richardlarocque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: Explicitly configure password file
Date: Sun, 06 Aug 2017 22:52:55 +0000
Message-ID: <27131.c320538161@nixpkgs.nixlore.dev>
In-Reply-To: <27131@nixpkgs.nixlore.dev>
References: <27131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27131#issuecomment-320538161
X-GitHub-Login: richardlarocque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, I couldn't figure out which tests were relevant, but I did write and run some tests of my own.

I used a script to rebuild and restart the mosquitto daemon under various configs:
```
#!/usr/bin/env bash

X=$(nix-build -A  'config.systemd.units."mosquitto.service".unit')/mosquitto.service
sudo cp $X /run/systemd/system/tmp-mosquitto.service
sudo systemctl daemon-reload
sudo systemctl restart tmp-mosquitto.service
```

And another script to verify its behavior:
```
#!/usr/bin/env ruby

[
  ["No auth",                        "mosquitto_pub -t 'test' -m 'Foo'"],
  ["Unregisterd user, no password",  "mosquitto_pub -u guest -t 'test' -m 'Foo'"],
  ["Registered user, no password",   "mosquitto_pub -u john -t 'test' -m 'Foo'"],
  ["Registered user, bad password",  "mosquitto_pub -u john -P 'badpass' -t 'test' -m 'Foo'"],
  ["Registered user, good password", "mosquitto_pub -u john -P '12345' -t 'test' -m 'Foo'"]
].each do |name, cmd|
	result = system(cmd + " 2>/dev/null") ? 'PASS' : 'FAIL'
	puts "#{name}: #{result}"
end
```

I hope this is sufficient.  My changes only touch configs, so I can't imagine how I could have broken package-building.

See also the notes on the related issue.  https://github.com/NixOS/nixpkgs/issues/27130
