From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: etcd not init etcd.pem with services.kubernetes.roles master
Date: Sun, 16 Jul 2023 19:06:30 +0000
Message-ID: <59364.c1637165037@nixpkgs.nixlore.dev>
In-Reply-To: <59364@nixpkgs.nixlore.dev>
References: <59364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59364#issuecomment-1637165037
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this issue when following the [wiki article for kubernetes](https://nixos.wiki/wiki/Kubernetes#Master) (on NixOS 23.11 (Tapir)). I used an identical configuration to the wiki.

First I had the issue with ETCD being unable to find the certs. I removed the old certs:

```shell
sudo rm /var/lib/kubernetes/secrets/ /var/lib/cfssl/ -rf
```

Then I changed the `kubeMasterHostname = "api.kube"` to `kubeMasterHostname = "localhost";`

Finally, I commented out the kubernetes configuration from my config. Ran rebuild switch. Then removed the comments, ran rebuild switch again.

Now I have a working master node :D 

(also, if you follow the wiki, you'll need to run `kubectl` with `sudo -E`, or change the permissions of the certificate dirs, good luck!)
