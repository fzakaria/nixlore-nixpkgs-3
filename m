From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minikube 0.23 cannot download localkube
Date: Sun, 19 Nov 2017 16:57:38 +0000
Message-ID: <31602.c345531733@nixpkgs.nixlore.dev>
In-Reply-To: <31602@nixpkgs.nixlore.dev>
References: <31602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31602#issuecomment-345531733
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into the same issue and did try the following:

```
$ minikube start --kubernetes-version=v1.8.0
Starting local Kubernetes v1.8.0 cluster...
Starting VM...
Getting VM IP address...
Moving files into cluster...
Downloading localkube binary
 148.56 MB / 148.56 MB [============================================] 100.00% 0s
Setting up certs...
Connecting to cluster...
Setting up kubeconfig...
Starting cluster components...
Kubectl is now configured to use the cluster.
```

Without setting the kubernetes version, I got the following output:

```
$ minikube start
Starting local Kubernetes v1.8.0+54e1cc9df cluster...
Starting VM...
Getting VM IP address...
Moving files into cluster...
E1119 17:51:04.756766   69761 start.go:222] Error updating cluster:  Error updating localkube from uri: Error attempting to download and cache localkube: Error getting localkube download url: Not a valid localkube version to download
================================================================================
An error has occurred. Would you like to opt in to sending anonymized crash
information to minikube to help prevent future errors?
To opt out of these messages, run the command:
	minikube config set WantReportErrorPrompt false
================================================================================
Please enter your response [Y/n]: 
```

I've also tried the mentioned PR #31621, it does build and run fine, but I did not find the `/usr/local/bin/localkube` in there. Anything like `minikube dashboard` did still fail. That's why I assume the suggested fix might not be the correct approach.
