From: "Zachaccino" <Zachaccino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "Unable to find an etc directory with fstab" upon launching NixOS on EC2
Date: Wed, 23 Oct 2019 06:01:39 +0000
Message-ID: <71770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71770
X-GitHub-Login: Zachaccino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Brief Description:
I built a NixOS image locally and launched it using AWS EC2. An error "ClientError: Unable to find an etc directory with fstab." was raised during launching the instance.

Might not be a bug on NixOS but I barely able to find anyone talking about this issue.

# Steps to reproduce the behavior:
1. Inside the `nixpkgs` directory. Build an image using this command: `nix-build -A amazonImage.x86_64-linux nixos/release.nix`

2. The image built is stored in `./result` directory named `nixos-amazon-image-20.03pre130979.gfedcba-x86_64-linux.vhd`
3. Upload this image to AWS S3 storage.
4. Use awscli to import and launch the image from S3.
5. Use awscli to check the status of the launch process and the error was produced here.

# Expected behavior
The NixOS image is successfully launched on EC2 and running normally.

# Screenshots
This is the output when I was checking the launch process. The status message indicates the error.
```
$ aws ec2 describe-import-image-tasks --import-task-ids import-ami-******************
{
    "ImportImageTasks": [
        {
            "Status": "deleted",
            "SnapshotDetails": [
                {
                    "Status": "completed",
                    "UserBucket": {
                        "S3Bucket": "my-amis",
                        "S3Key": "nixos-amazon-image-20.03pre130979.gfedcba-x86_64-linux.vhd"
                    },
                    "DiskImageSize": 1153721856.0,
                    "Description": "Test Server Image",
                    "Format": "VHD"
                }
            ],
            "Description": "My Server",
            "StatusMessage": "ClientError: Unable to find an etc directory with fstab.",
            "ImportTaskId": "import-ami-*****************"
        }
    ]
}
```
# Additional context
NixOS Version: 19.09
Nixpkgs Version: Just updated within a week.

# Failed Attempts
1. Used a clean install of Virtual Box NixOS to build the image, same error.
2. Used `ova` format instead of `amazonImage` like this: `nix-build -A ova.x86_64-linux nixos/release.nix`, same error.
3. Used an older version (19.03) to build the image, same error.
4. I opened the image using Virtual Box and I can confirm that the /etc/fstab is there.
5. The devs talked about this issue back in May 2019 and didn't seem to have a solution: `https://logs.nix.samueldr.com/nixos-dev/2019-05-10`

# Metadata
Something went wrong when retrieving Metadata..
```
nix: src/libexpr/attr-set.hh:54: void nix::Bindings::push_back(const nix::Attr&): Assertion `size_ < capacity_' failed.
zsh: abort (core dumped)  nix run nixpkgs.nix-info -c nix-info -m
```
Thanks everyone.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71770
