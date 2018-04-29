From: "akazakov" <akazakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: Add the kvm2 driver
Date: Sun, 29 Apr 2018 03:10:02 +0000
Message-ID: <39438.c385222134@nixpkgs.nixlore.dev>
In-Reply-To: <39438@nixpkgs.nixlore.dev>
References: <39438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39438#issuecomment-385222134
X-GitHub-Login: akazakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I got the same error, which I was able to get around by providing the version explicitly 
`minikube start --kubernetes-version v1.10.0 --vm-driver kvm2`

All seems to work after that 
```
Starting local Kubernetes v1.10.0 cluster...
Starting VM...
Getting VM IP address...
Moving files into cluster...
Downloading kubeadm v1.10.0
Downloading kubelet v1.10.0
Finished Downloading kubeadm v1.10.0
Finished Downloading kubelet v1.10.0
Setting up certs...
Connecting to cluster...
Setting up kubeconfig...
Starting cluster components...
Kubectl is now configured to use the cluster.
Loading cached images from config file.
```
