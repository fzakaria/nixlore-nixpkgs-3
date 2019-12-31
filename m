From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gcloud-sdk missing path of /usr/lib/google-cloud-sdk/bin/gcloud
Date: Tue, 31 Dec 2019 14:11:36 +0000
Message-ID: <76737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76737
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**To Reproduce**

```
nix-env -i kubectl
nix-env -i google-cloud-sdk

gcloud auth activate-service-account --key-file=/var/my-k8s-secrets/gcp.json
gcloud container clusters get-credentials  --region europe-west2-a    standard-cluster-1

kubectl get pods
```

The above generates a kubernetes kubectl config file with:
```
...
  user:
    auth-provider:
      config:
        cmd-args: config config-helper --format=json
        cmd-path: /usr/lib/google-cloud-sdk/bin/gcloud
        expiry-key: '{.credential.token_expiry}'
        token-key: '{.credential.access_token}'
      name: gcp
```

but /usr/lib/google-cloud-sdk/bin/gcloud does not exist

An error occurs when using `kubectl`:
```
error executing access token command "/usr/lib/google-cloud-sdk/bin/gcloud config config-helper --format=json": err=fork/exec /usr/lib/google-cloud-sdk/bin/gcloud: no such file or directory output= stderr= 
```

---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76737
