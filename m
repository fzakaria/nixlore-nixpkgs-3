From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCE NixOS image improvements
Date: Wed, 17 Aug 2016 19:43:11 +0000
Message-ID: <6991.c240524540@nixpkgs.nixlore.dev>
In-Reply-To: <6991@nixpkgs.nixlore.dev>
References: <6991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6991#issuecomment-240524540
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've edited the original post to get Google friendly checkboxes. Pasting the original here in case there was some loss of information.

```
Test Cases

● Does the virtual machine boot successfully?

● Does SSH work correctly?

● Do Google tools/scripts work correctly?

○ Does the virtual machine reach the “running” state within a hard cutoff time?

○ Can users send/receive data from an external IP?

○ Can users SSH into the virtual machine within a hard cutoff time?

○ Can only authorized users SSH into the virtual machine?

○ Google Daemon

■ Is the Google Daemon installed?

■ When an SSH key is added to the metadata, is a new user account

created for the image? For each SSH key in the metadata, is there

exactly one user account?

● Is the image configured with the proper options?

● Are the correct packages installed?

■ Is the account manager job running?

■ Is the address manager job running?

○ Google Startup Scripts

■ Are the Google Startup Scripts installed?

■ Do the Google Startup Scripts work?

■ Can user startup scripts be downloaded and run successfully?

○ Image Bundle

■ Is the Image Bundle installed?

■ Does the image bundle work with basic options?

■ Does the image bundle work with all options?

○ Are the recommended options in the Building a Google Compute Engine Image

guide set correctly?

Note: This test case is Linux­specific.

○ Python 2.6+: Is this installed?

○ Sshd: Is this installed?

○ ISC DHCP Client: Is this installed? Is the set­hostname hook set?

○ gcloud [Cloud SDK]: Is this installed? Can this run successfully?

○ GSUtil: Is this installed? Can this run successfully?

● Are important packages at the correct versions?

○ Ssh: Is this installed?

Note: Individual CLI tools such as gcloud/gsutil will be eventually be deprecated

in favor of the unified Cloud SDK CLI tool.

○ Are gcloud/gsutil at the correct version we intend to ship with the image?

○ Do gcloud/gsutil version upgrades work with the image?

● Is the image ​sparse​?

Continuous Validation Process

● Is network performance acceptable?

● Is boot time acceptable?

● Is SSH time acceptable?

○ Does networking performance exceed the maximum acceptable threshold?

○ Does networking performance over time (week over week) stay acceptable?

○ Does boot time exceed the maximum acceptable threshold?

○ Does boot time stay low for X% of boots?

○ Does boot time over time (week over week) stay acceptable?

○ Do SSH connections succeed within the maximum acceptable threshold?

○ Does SSH connection time stay low for X% of SSH connections?

○ Does SSH connection time over time (week over week) stay acceptable?
```
