From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AWS ARM A1 instances
Date: Tue, 03 Nov 2020 19:47:48 +0000
Message-ID: <52779.c721339829@nixpkgs.nixlore.dev>
In-Reply-To: <52779@nixpkgs.nixlore.dev>
References: <52779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52779#issuecomment-721339829
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, I verified these images are working nicely, specifically this build: https://hydra.nixos.org/build/129496702

Maybe I'm missing something, but it appears it's not possible to use `aws ec2 import-image --architecture arm64` directly. It complains with `Parameter architecture=arm64 has an invalid format`, despite the manpage saying it should work. Instead, import-snapshot + register-image is what you want.

I'm not sure if the code that pushes the existing x86 images is public somewhere. I'd be happy to take a look, at least.

If anyone else wants to try this:

- You'll need to create an IAM role  `vmimport`, documented here: https://docs.aws.amazon.com/vm-import/latest/userguide/vmie_prereqs.html#vmimport-role

- Place the VHD from the above Hydra link somewhere on S3.

- `aws ec2 import-snapshot --disk-container Format=VHD,UserBucket="{S3Bucket=YOUR-BUCKET,S3Key=nixos-amazon-image-20.09.1599.d105075a1fd-aarch64-linux.vhd}"`

  Replace `YOUR-BUCKET` and maybe the filename.

- Monitor progress with `aws ec2 describe-import-snapshot-tasks` until it says `completed`

- `aws ec2 register-image --cli-input-json "$(<register-image.json)"`

  You can use CLI arguments for this, but I preferred providing this input as JSON.

  ```
  {
    "Name": "NixOS-20.09-aarch64",
    "Description": "NixOS-20.09-aarch64",
    "VirtualizationType": "hvm",
    "Architecture": "arm64",
    "EnaSupport": true,
    "SriovNetSupport": "simple",
    "RootDeviceName": "/dev/xvda",
    "BlockDeviceMappings": [
      {
        "DeviceName": "/dev/xvda",
        "Ebs": {
          "DeleteOnTermination": true,
          "SnapshotId": "snap-00000000000000000",
          "VolumeSize": 3,
          "VolumeType": "gp2"
        }
      }
    ]
  }
  ```
  Replace `snap-00000000000000000` with your actual snapshot ID.

  You can get a full template with all options using `aws ec2 register-image --generate-cli-skeleton`
