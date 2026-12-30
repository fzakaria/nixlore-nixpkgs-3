From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_37: add missing embedded gateway-api-crd helm chart
Date: Wed, 30 Dec 2026 19:44:29 +0000
Message-ID: <577556.rc5102332292@nixpkgs.nixlore.dev>
In-Reply-To: <577556.rc5102034033@nixpkgs.nixlore.dev>
References: <577556@nixpkgs.nixlore.dev> <577556.rc5102034033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577556#discussion_r5102332292
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/update-script.sh b/pkgs/applications/networking/cluster/k3s/update-script.sh
> @@ -47,36 +47,35 @@ CNIPLUGINS_SHA256=$(nix-prefetch-url --quiet --unpack \
> [...]
> -    echo "New manifest charts added, the packaging scripts will need to be updated: ${CHART_FILES}"
> +# Every chart referenced by a HelmChart manifest must be embedded as a static
> +# file, otherwise its helm-install job fails with a 404. Discovery mirrors
> +# k3s's own scripts/download.
> +CHART_FILES=( $(grep -rlF HelmChart "${K3S_STORE_PATH}/manifests/" | xargs yq eval --no-doc .spec.chart | xargs -n1 basename) )
> +
> +if [[ "${#CHART_FILES[@]}" == "0" ]]; then
> +    echo "No HelmChart manifests found in ${K3S_STORE_PATH}/manifests"

Ah sorry this would obviously fail for other versions, ignore my comment
