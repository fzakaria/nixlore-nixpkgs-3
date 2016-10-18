From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: Pass required --report-stats opt
Date: Tue, 18 Oct 2016 21:58:25 +0000
Message-ID: <19591.c254651763@nixpkgs.nixlore.dev>
In-Reply-To: <19591@nixpkgs.nixlore.dev>
References: <19591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19591#issuecomment-254651763
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, the problem is that some or all of these configuration keys need to be absent from the configuration file if the respective files do not exist:

```
tls_certificate_path: "${cfg.tls_certificate_path}"
tls_private_key_path: "${cfg.tls_private_key_path}"
tls_dh_params_path: "${cfg.tls_dh_params_path}"
signing_key_path: "/var/lib/matrix-synapse/homeserver.signing.key"
```

Otherwise synapse will choke and those keys will not be generated.

We might be able to include these conditionally like you've done with `${optionalString (cfg.tls_private_key_path != null) ''` but I'd like to find out first whether synapse takes `--keys-directory` into account for purposes other than generating keys.  `.homeserver-wrapped -h` implies not:

```
  --keys-directory DIRECTORY
                        Used with 'generate-*' options to specify where files
                        such as certs and signing keys should be stored in,
                        unless explicitly specified in the config.
```

Opening PR to revert this, I will look into it more.
