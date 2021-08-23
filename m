From: "mbr" <mbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildImage: schema upgrade
Date: Mon, 23 Aug 2021 09:35:27 +0000
Message-ID: <75275.c903603748@nixpkgs.nixlore.dev>
In-Reply-To: <75275@nixpkgs.nixlore.dev>
References: <75275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75275#issuecomment-903603748
X-GitHub-Login: mbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This would require some care and testing with various registries to ensure nothing breaks. Can you get an idea of what the JSON is that podman receives?

I tried by observing the logs from `podman --log-level=debug pull ...`:
```
time="2021-08-23T11:13:43+02:00" level=debug msg="GET https://ourregistry.com/v2/"
time="2021-08-23T11:13:44+02:00" level=debug msg="Ping https://ourregistry.com/v2/ status 401"
time="2021-08-23T11:13:44+02:00" level=debug msg="GET https://ourregistry.com/service/token?<redacted>"
time="2021-08-23T11:13:44+02:00" level=debug msg="GET https://ourregistry.com/v2/project/pdf-service/manifests/latest"
time="2021-08-23T11:13:44+02:00" level=debug msg="Content-Type from manifest GET is \"application/vnd.docker.distribution.manifest.v2+json\""
time="2021-08-23T11:13:44+02:00" level=debug msg="Using blob info cache at /home/marc/.local/share/containers/storage/cache/blob-info-cache-v1.boltdb"
time="2021-08-23T11:13:44+02:00" level=debug msg="IsRunningImageAllowed for image docker:ourregistry.com/project/pdf-service:latest"
time="2021-08-23T11:13:44+02:00" level=debug msg=" Using default policy section"
time="2021-08-23T11:13:44+02:00" level=debug msg=" Requirement 0: allowed"
time="2021-08-23T11:13:44+02:00" level=debug msg="Overall: allowed"
time="2021-08-23T11:13:44+02:00" level=debug msg="Downloading /v2/project/pdf-service/blobs/sha256:7e289c0da1cbae51ba2d3b18c4f5fddf070e7da1ba28bec0d3c31d12a31b8ca9"
time="2021-08-23T11:13:44+02:00" level=debug msg="GET https://ourregistry.com/v2/project/pdf-service/blobs/sha256:7e289c0da1cbae51ba2d3b18c4f5fddf070e7da1ba28bec0d3c31d12a31b8ca9"
time="2021-08-23T11:13:44+02:00" level=debug msg="Error pulling image ref //ourregistry.com/project/pdf-service:latest: Error parsing image configuration: json: cannot unmarshal string into Go struct field ImageConfig.config.Entrypoint of type []string"
  json: cannot unmarshal string into Go struct field ImageConfig.config.Entrypoint of type []string
Error: Error parsing image configuration: json: cannot unmarshal string into Go struct field ImageConfig.config.Entrypoint of type []string
```
After tinkering with the login for a bit, this is the last request received:
```console
$ curl -vu 'username:password' 'https://ourregistry.com/v2/project/pdf-service/blobs/sha256:7e289c0da1cbae51ba2d3b18c4f5fddf070e7da1ba28bec0d3c31d12a31b8ca9'

{
  "architecture": "amd64",
  "config": {
    "Entrypoint": "/nix/store/f0wxd5d8ydsdrrscnd5yz6axkwfk71b4-pdf-service/bin/pdf-service",
    "Env": [
      "TMPDIR=/",
      "LATEXMK=/nix/store/dlqzpjxb8yh9pw1hzwbvpsw7gzysz1fb-texlive-combined-2019/bin/latexmk"
    ],
    "ExposedPorts": {
      "8080/tcp": {}
    }
  },
  "created": "1970-01-01T00:00:01Z",
  "os": "linux",
  "rootfs": {
    "diff_ids": [
      "sha256:967c32a61522019bc7cc3e4b917e920c9052e192cde8e8d09a9e3533cfff3cf7"
    ],
    "type": "layers"
  },
  "history": [
    {
      "created": "1970-01-01T00:00:01Z"
    }
  ]
}
```
This looks like the JSON file that is part of the container.
