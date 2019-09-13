From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/azure: revamp, make it easy to do ongoing maintenance
Date: Fri, 13 Sep 2019 13:46:20 +0000
Message-ID: <62635.c531243320@nixpkgs.nixlore.dev>
In-Reply-To: <62635@nixpkgs.nixlore.dev>
References: <62635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62635#issuecomment-531243320
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
sundials@sundials:~/nixpkgs/nixos/maintainers/scripts/azure$ azsigimage="$(group=nixos-user-vhds ./create-sig-image-version.sh "1.0.0" "${azimage}")"
+ set -euo pipefail
+ group=nixos-user-vhds
+ sig_imageversion=1.0.0
+ shift
+ imageid='{
  "id": "/subscriptions/9ea70aed-5274-4570-acd6-7066d8382e36/resourceGroups/nixos-user-vhds",
  "location": "westus2",
  "managedBy": null,
  "name": "nixos-user-vhds",
  "properties": {
    "provisioningState": "Succeeded"
  },
  "tags": null,
  "type": "Microsoft.Resources/resourceGroups"
}
{
  "creationData": {
    "createOption": "Upload",
    "imageReference": null,
    "sourceResourceId": null,
    "sourceUri": null,
    "storageAccountId": null
  },
  "diskIopsReadWrite": 240,
  "diskMbpsReadWrite": 50,
  "diskSizeGb": 50,
  "diskState": "ActiveUpload",
  "encryptionSettingsCollection": null,
  "hyperVgeneration": "V1",
  "id": "/subscriptions/9ea70aed-5274-4570-acd6-7066d8382e36/resourceGroups/nixos-user-vhds/providers/Microsoft.Compute/disks/nixos_1903_20190911_103149",
  "location": "westus2",
  "managedBy": null,
  "name": "nixos_1903_20190911_103149",
  "osType": null,
  "provisioningState": "Succeeded",
  "resourceGroup": "nixos-user-vhds",
  "sku": {
    "name": "Premium_LRS",
    "tier": "Premium"
  },
  "tags": {},
  "timeCreated": "2019-09-13T08:41:56.078229+00:00",
  "type": "Microsoft.Compute/disks",
  "zones": null
}
INFO: Scanning...

Job 37bf3682-4d04-5449-4917-2d9c4bda9de7 has started
Log file is located at: /home/sundials/.azcopy/37bf3682-4d04-5449-4917-2d9c4bda9de7.log

0 Done, 0 Failed, 1 Pending, 0 Skipped, 1 Total, 2-sec Throughput (Mb/s): 335.4941                                


Job 37bf3682-4d04-5449-4917-2d9c4bda9de7 summary
Elapsed Time (Minutes): 18.7028
Total Number Of Transfers: 1
Number of Transfers Completed: 1
Number of Transfers Failed: 0
Number of Transfers Skipped: 0
TotalBytesTransferred: 53687091712
Final Job Status: Completed

/subscriptions/9ea70aed-5274-4570-acd6-7066d8382e36/resourceGroups/nixos-user-vhds/providers/Microsoft.Compute/images/nixos_1903_20190911_103149'
+ shift
+ gallery=nixosvhds
+ publisher=nixos
+ offer=nixos
+ sku=nixos
+ sig_imagename=nixos
+ az group create -n nixos-user-vhds -l westus2
+ az sig create --resource-group nixos-user-vhds --gallery-name nixosvhds
+ az sig image-definition create --resource-group nixos-user-vhds --gallery-name nixosvhds --gallery-image nixos --publisher nixos --offer nixos --sku nixos --os-type linux
+ az sig image-version create --resource-group nixos-user-vhds --gallery-name nixosvhds --gallery-image-definition nixos --gallery-image-version 1.0.0 --target-regions WestCentralUS WestUS2 WestUS --replica-count 2 --managed-image '{
  "id": "/subscriptions/9ea70aed-5274-4570-acd6-7066d8382e36/resourceGroups/nixos-user-vhds",
  "location": "westus2",
  "managedBy": null,
  "name": "nixos-user-vhds",
  "properties": {
    "provisioningState": "Succeeded"
  },
  "tags": null,
  "type": "Microsoft.Resources/resourceGroups"
}
{
  "creationData": {
    "createOption": "Upload",
    "imageReference": null,
    "sourceResourceId": null,
    "sourceUri": null,
    "storageAccountId": null
  },
  "diskIopsReadWrite": 240,
  "diskMbpsReadWrite": 50,
  "diskSizeGb": 50,
  "diskState": "ActiveUpload",
  "encryptionSettingsCollection": null,
  "hyperVgeneration": "V1",
  "id": "/subscriptions/9ea70aed-5274-4570-acd6-7066d8382e36/resourceGroups/nixos-user-vhds/providers/Microsoft.Compute/disks/nixos_1903_20190911_103149",
  "location": "westus2",
  "managedBy": null,
  "name": "nixos_1903_20190911_103149",
  "osType": null,
  "provisioningState": "Succeeded",
  "resourceGroup": "nixos-user-vhds",
  "sku": {
    "name": "Premium_LRS",
    "tier": "Premium"
  },
  "tags": {},
  "timeCreated": "2019-09-13T08:41:56.078229+00:00",
  "type": "Microsoft.Compute/disks",
  "zones": null
}
INFO: Scanning...

Job 37bf3682-4d04-5449-4917-2d9c4bda9de7 has started
Log file is located at: /home/sundials/.azcopy/37bf3682-4d04-5449-4917-2d9c4bda9de7.log

0 Done, 0 Failed, 1 Pending, 0 Skipped, 1 Total, 2-sec Throughput (Mb/s): 335.4941                                


Job 37bf3682-4d04-5449-4917-2d9c4bda9de7 summary
Elapsed Time (Minutes): 18.7028
Total Number Of Transfers: 1
Number of Transfers Completed: 1
Number of Transfers Failed: 0
Number of Transfers Skipped: 0
TotalBytesTransferred: 53687091712
Final Job Status: Completed

/subscriptions/9ea70aed-5274-4570-acd6-7066d8382e36/resourceGroups/nixos-user-vhds/providers/Microsoft.Compute/images/nixos_1903_20190911_103149'
Id /subscriptions/9ea70aed-5274-4570-acd6-7066d8382e36/resourceGroups/nixos-user-vhds/providers/Microsoft.Compute/images/{
  "id": "/subscriptions/9ea70aed-5274-4570-acd6-7066d8382e36/resourceGroups/nixos-user-vhds",
  "location": "westus2",
  "managedBy": null,
  "name": "nixos-user-vhds",
  "properties": {
    "provisioningState": "Succeeded"
  },
  "tags": null,
  "type": "Microsoft.Resources/resourceGroups"
}
{
  "creationData": {
    "createOption": "Upload",
    "imageReference": null,
    "sourceResourceId": null,
    "sourceUri": null,
    "storageAccountId": null
  },
  "diskIopsReadWrite": 240,
  "diskMbpsReadWrite": 50,
  "diskSizeGb": 50,
  "diskState": "ActiveUpload",
  "encryptionSettingsCollection": null,
  "hyperVgeneration": "V1",
  "id": "/subscriptions/9ea70aed-5274-4570-acd6-7066d8382e36/resourceGroups/nixos-user-vhds/providers/Microsoft.Compute/disks/nixos_1903_20190911_103149",
  "location": "westus2",
  "managedBy": null,
  "name": "nixos_1903_20190911_103149",
  "osType": null,
  "provisioningState": "Succeeded",
  "resourceGroup": "nixos-user-vhds",
  "sku": {
    "name": "Premium_LRS",
    "tier": "Premium"
  },
  "tags": {},
  "timeCreated": "2019-09-13T08:41:56.078229+00:00",
  "type": "Microsoft.Compute/disks",
  "zones": null
}
INFO: Scanning...

Job 37bf3682-4d04-5449-4917-2d9c4bda9de7 has started
Log file is located at: /home/sundials/.azcopy/37bf3682-4d04-5449-4917-2d9c4bda9de7.log

0 Done, 0 Failed, 1 Pending, 0 Skipped, 1 Total, 2-sec Throughput (Mb/s): 335.4941                                


Job 37bf3682-4d04-5449-4917-2d9c4bda9de7 summary
Elapsed Time (Minutes): 18.7028
Total Number Of Transfers: 1
Number of Transfers Completed: 1
Number of Transfers Failed: 0
Number of Transfers Skipped: 0
TotalBytesTransferred: 53687091712
Final Job Status: Completed

/subscriptions/9ea70aed-5274-4570-acd6-7066d8382e36/resourceGroups/nixos-user-vhds/providers/Microsoft.Compute/images/nixos_1903_20190911_103149 is not a valid resource reference.
sundials@sundials:~/nixpkgs/nixos/maintainers/scripts/azure$ 

```
