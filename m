From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: Add module parameter extraConfigFiles
Date: Sun, 07 Jan 2018 19:41:26 +0000
Message-ID: <33276.c355846875@nixpkgs.nixlore.dev>
In-Reply-To: <33276@nixpkgs.nixlore.dev>
References: <33276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33276#issuecomment-355846875
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it updated, example results form quick local test runs.

Using no `extraConfigFiles`:

```
ExecStart=/nix/store/f4g8ym6pk6w3g8fb1wk3b4g75p1vfhhl-python2.7-matrix-synapse-0.25.1/bin/homeserver \
  --config-path /nix/store/nmnb1zmni95csqfljwidiyz5mwgn3r1c-homeserver.yaml \
  --keys-directory /var/lib/matrix-synapse
```

And using `extraConfigFiles`:

```
ExecStart=/nix/store/f4g8ym6pk6w3g8fb1wk3b4g75p1vfhhl-python2.7-matrix-synapse-0.25.1/bin/homeserver \
  --config-path /nix/store/nmnb1zmni95csqfljwidiyz5mwgn3r1c-homeserver.yaml \
  --config-path /run/keys/matrix-synapse-secret-config \
  --keys-directory /var/lib/matrix-synapse
```
