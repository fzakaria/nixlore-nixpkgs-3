From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildImage: schema upgrade
Date: Sun, 22 Aug 2021 22:58:32 +0000
Message-ID: <75275.c903343039@nixpkgs.nixlore.dev>
In-Reply-To: <75275@nixpkgs.nixlore.dev>
References: <75275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75275#issuecomment-903343039
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would require some care and testing with various registries to ensure nothing breaks. Can you get an idea of what the JSON is that podman receives?
```
Trying to pull ourregistry.com/ourimage:latest...
  json: cannot unmarshal string into Go struct field ImageConfig.config.Entrypoint of type []string
Error: Error parsing image configuration: json: cannot unmarshal string into Go struct field ImageConfig.config.Entrypoint of type []string
```
That would help confirm and pinpoint the issue.
