From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aarch64 support on Jetson TX1
Date: Fri, 28 Jul 2017 19:47:58 +0000
Message-ID: <27602.c318745909@nixpkgs.nixlore.dev>
In-Reply-To: <27602@nixpkgs.nixlore.dev>
References: <27602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27602#issuecomment-318745909
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed the XUSB patch which solved the problem as expected (with the image uploaded to the same URL).

I can't reproduce the nouveau problem on the unit I managed to borrow. On the stock U-Boot (`U-Boot 2015.07-rc2-g78c8468 (Nov 09 2016 - 19:39:36 -0800)`) nouveau doesn't even attempt to probe and on a mainline one (`2017.07`) it probes fine and I do get a `/dev/dri/renderD128`. (I tried to run kmscube but didn't manage to get hardware acceleration).

BTW the stock U-Boot boots fine with multiprocessor support when the following is done (from http://elinux.org/Jetson/TX1_Upstream_Kernel):
````
Tegra210 (P2371-2180) # setenv fdtfile "nvidia/tegra210-p2371-2180.dtb"
Tegra210 (P2371-2180) # setenv fdt_copy_node_names /cpus:/psci        
````
