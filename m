From: "mbr" <mbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildImage: schema upgrade
Date: Sun, 22 Aug 2021 21:44:44 +0000
Message-ID: <75275.c903334673@nixpkgs.nixlore.dev>
In-Reply-To: <75275@nixpkgs.nixlore.dev>
References: <75275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75275#issuecomment-903334673
X-GitHub-Login: mbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We ran into this bug as well. Situation:

1. Ran a cluster on an older kubernetes version (hosted by digital ocean, 1.19?).
2. Upgrade major versions three times, now at version
3. **All (!) pods based on `dockerTools`-created images fail to start** with the following error:
   ```
   rpc error: code = Unknown desc = failed to pull and unpack image "[ourregistry]/[ourimage]:latest": unmarshal image config: json: cannot unmarshal string into Go struct field ImageConfig.config.Entrypoint of type []string
   ```

(We use harbour as a registry).

We observe the following issues:

* `docker pull ourregistry.com/ourimage:latest` works.
* `podman pull ourregistry.com/ourimage:latest` does not work and gives the same error:
   ```
   Trying to pull ourregistry.com/ourimage:latest...
     json: cannot unmarshal string into Go struct field ImageConfig.config.Entrypoint of type []string
   Error: Error parsing image configuration: json: cannot unmarshal string into Go struct field ImageConfig.config.Entrypoint of type []string
   ```

Docker version used for local testing: `Docker version 19.03.12, build v19.03.12`
Podman version used for local testing: `podman version 3.0.1`

Our whole production system is now dead in the water :( My current guess is that

a. `dockerTools` produces images that cannot be run by `podman`, only `docker`, and
b. kubelet runs containers via podman instead of docker, at least on DOKS

This issue seems to suspect that it is a schema version, I am unsure at this point. We can run `docker manifest inspect ourregistry.com/ourimage:latest`: 

```
{
	"schemaVersion": 2,
	"mediaType": "application/vnd.docker.distribution.manifest.v2+json",
	"config": {
		"mediaType": "application/vnd.docker.container.image.v1+json",
		"size": 601,
		"digest": "sha256:7e289c0da1cbae51ba2d3b18c4f5fddf070e7da1ba28bec0d3c31d12a31b8ca9"
	},
	"layers": [
		{
			"mediaType": "application/vnd.docker.image.rootfs.diff.tar.gzip",
			"size": 284587299,
			"digest": "sha256:14c04414b7115b4d6c669beb8784141e4fa0734dec4c3fdeed73077f1b596b23"
		}
	]
}
```

It does seem to be version 2.

@felschr Did you manage to solve this?

Edit:

From the [Digital Ocean Kubernetes Changelog](https://docs.digitalocean.com/products/kubernetes/changelog/#1202-do0-2021-02-02):

> Starting with DigitalOcean Kubernetes 1.20, containerd is used as the container runtime. Previous releases used Docker. This change reflects the upstream deprecation of dockershim in Kubernetes 1.20.

This seems to be in line with the observed issues.
