From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minikube and its drivers
Date: Tue, 03 Jul 2018 00:12:50 +0000
Message-ID: <34448.c401974471@nixpkgs.nixlore.dev>
In-Reply-To: <34448@nixpkgs.nixlore.dev>
References: <34448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34448#issuecomment-401974471
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to work here:
```
$ minikube start --vm-driver virtualbox
[…]
$ helm init
[…]
$ helm install stable/minio
[…]
$ kubectl get pvc
AME              STATUS    VOLUME                                     CAPACITY   ACCESS MODES   STORAGECLASS   AGE
alert-yak-minio   Bound     pvc-02d66d50-7e54-11e8-a864-08002748b3c9   10Gi       RWO            standard       1m
$ kubectl get pv
NAME                                       CAPACITY   ACCESS MODES   RECLAIM POLICY   STATUS    CLAIM                     STORAGECLASS   REASON    AGE
pvc-02d66d50-7e54-11e8-a864-08002748b3c9   10Gi       RWO            Delete           Bound     default/alert-yak-minio   standard                 2m
```

Same goes for `minikube start --vm-driver kvm2`.

Note this was on unstable at 85497a3b06ee7e333aaabcf6cdbcb163ae5dda99, (minikube 0.27.0, helm 2.9.1, virtualbox 5.2.12 and libvirt 4.4.0)
